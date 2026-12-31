// license 
// version 
// contract
// import
// data types
    // mapping 
    // unint etc
// modifier
// errors
error StudentNotFound();
// require
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;
import {TechcrushActors} from "./TechcrushActor.sol";
contract TechcrushGrades is TechcrushActors {

    error StudentCreatedAlready();
    // tutor can create a student 
    struct Student {
        string name;
        address student;
        uint256 score;
        bool hasPassed;
        bool studentCreated;
    }    

    uint256 public gradingFunds;

    mapping (address => Student) private studentFiles;
                // address    | Student files
                // address 2  | studetn files2 
    
    // YOU TRYING TO CREATE A Student account
    // msg.sender is an account that you are using to call a fucntion, an address 
    // msg.value is the amount you are paying in ether to a contract for a trasaction, in number(UINT256)
    function createStudent(
        string memory _name,
        address _studentAccount
    ) public payable {
        // check
        // if a student have been created before, do not allow the student recreate a file
        if (studentFiles[_studentAccount].studentCreated == true) {
            revert StudentCreatedAlready();
        }
        // lets saying taking 2 eth
        // effect 
        studentFiles[_studentAccount] = Student({
            name: _name,
            student: _studentAccount,
            score: 0,
            hasPassed: false,
            studentCreated: true

        });
        //we will add the data to the struct mapping student files 
        
        // interactions
        // take the stuent 2 eth
        gradingFunds = gradingFunds + msg.value;
    }

    /// @notice this is used to record scored by the tutor. 

    function recordStudentScores(
        string memory _name,
        address _studentAccount,
        uint256 _score,
    ) public {
        // CHECK
        // it will check that only the tutor can record a student score. it will check this by allowing only the permitted address from the m_tutors mapping
        if (m_tutors[msg.sender] != true) {
            revert wrongTutor();
        }
        // 2) if the student does not pay 2eth during createStudent function, dont allow tutor to record his score

        // check that the tutor can not score a student 0 and cant score a student more than 100
        // ||: OR
        if (_score <= 0 || _score > 100  ) {
            revert wrongScore();
        }
        // if ( _score > 100) {
        //     revert wrongScore();
        // }
        // EFFECT
        // record the score of a student
        // we will update the Student struct, by putting the student score, student haspassed boolean.
        studentFiles[_studentAccount] = Student({
            name: _name,
            student: _studentAccount,
            score: _score,
            hasPassed:_score > 65,
            studentCreated: true
        });
        // assignment
        // 1). add a logic that if the  student scored above 65%, change the hasPassed to true if not set to false
        // Interaction
    }

    // 3 assignment
    function viewGrade() public view returns(uint256 scores, bool hasPassed) {
        student memory student = studentFiles[msg.sender];
        return (student.score, student.hasPassed);
    }

    // also add anymore function into this project
    
    function doAdd(uint256 x, uint256 y) public pure returns(uint256) {
       return (x + y);
    }
    // New function
function updateStudentName(
    address _studentAccount,
    string memory _newName
) public {
    if (m_tutors[msg.sender] != true) {
        revert wrongTutor();
    }

    if (!studentFiles[_studentAccount].studentCreated) {
        revert StudentNotFound();
    }

    studentFiles[_studentAccount].name = _newName;
}
}
